// Script to open and close sidebar
function openSidebar() {
  const sidebar = document.getElementById("mySidebar");
  const overlay = document.getElementById("myOverlay");

  console.log("Opening sidebar"); // Debug
  console.log("Sidebar element:", sidebar); // Debug
  console.log("Overlay element:", overlay); // Debug

  if (sidebar) sidebar.classList.add("active");
  if (overlay) overlay.classList.add("active");
}

function closeSidebar() {
  const sidebar = document.getElementById("mySidebar");
  const overlay = document.getElementById("myOverlay");

  console.log("Closing sidebar"); // Debug

  if (sidebar) sidebar.classList.remove("active");
  if (overlay) overlay.classList.remove("active");
}

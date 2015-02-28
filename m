From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pygtk: cannot import gtk
Date: Sat, 28 Feb 2015 14:51:41 +0000
Message-ID: <6607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6607
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a python script that requires gtk, I installed pygtk but, the gtk module isn't directly available, instead it's put under a directory gtk-2.0 in site-packages, should the gtk directory there be moved outside, and then link gtk-2.0/gtk to site-packages?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6607

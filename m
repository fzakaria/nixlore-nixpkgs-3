From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome 3 should include the Cantarell font
Date: Thu, 23 Oct 2014 09:07:26 +0000
Message-ID: <4633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4633
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome uses Cantarell font by default for everything. But installing Gnome does not install Cantarell. In practice, in the gnome tweak tool, Cantarell is shown as the font currently used, but it is wrong, a default font is used instead. To verify:
1. open gnome tweak tool
2. select the "Fonts" tab, you will see Cantarell
3. click on one of the Cantarell buttons
4. you won't see Cantarell anymore in the list
   
   I recommend setting Cantarell as a dependency of Gnome 3

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4633

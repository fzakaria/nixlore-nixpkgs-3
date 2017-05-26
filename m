From: "jarry9" <jarry9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamviewer portable should be as a new package
Date: Fri, 26 May 2017 19:12:55 +0000
Message-ID: <26137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26137
X-GitHub-Login: jarry9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

there is a nix package for teamviewer. It works properly. But it needs root rights of the operating system, because it start a background service. If the service does not run, teamviewer GUI not starts. Thats normal behavior of official portable package.

But there is a official portable (standalone) package for linux:
https://download.teamviewer.com/download/teamviewer_i386.tar.xz
(the download link can be found from this page:  https://www.teamviewer.com/tr/download/linux/ )

This standalone package runs (after extracted) directly without starting any background service. This is an official package of teamviewer. So we have another option: starting teamviewer without root rights. 

Please create a new nix package which should be independed from normal nix teamviewer package. 

I check a little bit, the dependencies of the portable and deb installer's executable are same. It will be simplier to create the portable nix than installers package.

Thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26137

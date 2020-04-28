From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xpra tracking issue
Date: Tue, 28 Apr 2020 03:45:12 +0000
Message-ID: <86164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86164
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the problem** 

Xpra works well on nixos, however, there are still several missing features/areas for improvement.

**Missing Features**
* [ ] ipynotify (pyinotify can be added to propagated build inputs fairly easily)
* [ ] Avahi/printer sharing (half of this is easy, since it just involves adding avahi to propagated build inputs, but also will require patching how xpra calls lpinfo)
* [ ] Nvenc (now that pycuda is working, should just have to add to propagated build inputs)
* [ ] Webcam forwarding (requires 'v4l2loopback' kernel module is installed and loaded)
* [ ] Allow virtualglrun to render apps to xpra
* [ ] Make xpra work on darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86164

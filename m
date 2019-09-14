From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get navi10 (RX 5700 XT) amdgpu working
Date: Sat, 14 Sep 2019 18:00:34 +0000
Message-ID: <68809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68809
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening this issue to track progress on getting a shiny new amd graphics card working, in case anyone else is thinking about picking up one of these (RX 5700{, XT})

My branch is here: ~https://github.com/NixOS/nixpkgs/compare/master...jb55:navi10~

EDIT: ^ branch no longer needed, this is all in `nixos-unstable`

Progress

- [x] Kernel works
- [x] GPU firmware loads and appears to work.
- [x] [llvm 9](https://gitlab.freedesktop.org/mareko/mesa/commit/594010e366f911581ca0a4471a9d9fa68116514f)
- [x] x11 working (currently just show a black screen)
- [x] kmscube works
- [x] wayland works

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68809

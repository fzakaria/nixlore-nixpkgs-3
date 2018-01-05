From: "TerkiKerel" <TerkiKerel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opera does not starts
Date: Fri, 05 Jan 2018 19:41:10 +0000
Message-ID: <33479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33479
X-GitHub-Login: TerkiKerel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I updated opera browser. But now it does not starts. I try to open it from command line to see the error:

/nix/store/09fg6vjwv1fq875b6450gyqxd6mvdlzn-opera-48.0.2685.52/lib/x86_64-linux-gnu/opera/opera: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
[0105/223712.829145:FATAL:zygote_host_impl_linux.cc(182)] Check failed: ReceiveFixedMessage(fds[0], kZygoteBootMessage, sizeof(kZygoteBootMessage), &boot_pid).
#0 0x000001cbca87 <unknown>
#1 0x000001cd1c01 <unknown>
#2 0x000000f674b7 <unknown>
#3 0x000000f66816 <unknown>
#4 0x000000f66d2d <unknown>
#5 0x000000c132c5 <unknown>
#6 0x000000c198b9 <unknown>
#7 0x00000078d976 <unknown>
#8 0x000001cb6afe <unknown>
#9 0x000001cb742d <unknown>
#10 0x000002cf2e77 <unknown>
#11 0x000001cb60b2 <unknown>
#12 0x0000004294ec OperaMain
#13 0x7f274a935040 __libc_start_main
#14 0x000000428860 <unknown>

/nix/store/09fg6vjwv1fq875b6450gyqxd6mvdlzn-opera-48.0.2685.52/lib/x86_64-linux-gnu/opera/opera_crashreporter: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
Aborted (core dumped)

Thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33479

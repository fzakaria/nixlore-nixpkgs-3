From: "n0099" <n0099@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tiny Mouse Cursor in with HiDPI screen in clion/intellij/...
Date: Sun, 28 Dec 2025 07:17:56 +0000
Message-ID: <45942.c3694526620@nixpkgs.nixlore.dev>
In-Reply-To: <45942@nixpkgs.nixlore.dev>
References: <45942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45942#issuecomment-3694526620
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, add [`-Dawt.toolkit.name=WLToolkit`](https://youtrack.jetbrains.com/issue/IJPL-178704/Linux-cursor-smaller-than-system-wide#focus=Comments-27-12158600.0-0) that introduced in [`2024.2`](https://blog.jetbrains.com/platform/2024/07/wayland-support-preview-in-2024-2/) to JVM options will resize the cursor size according env var `$XCURSOR_SIZE`, but UI layout will be shifted.

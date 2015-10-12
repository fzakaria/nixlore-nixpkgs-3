From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable channel hasn't updated for 14+ days
Date: Mon, 12 Oct 2015 14:35:06 +0000
Message-ID: <10353.c147414757@nixpkgs.nixlore.dev>
In-Reply-To: <10353@nixpkgs.nixlore.dev>
References: <10353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10353#issuecomment-147414757
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a bug preventing OpenGL in a 32-bit qemu (see e.g. discussion on #9983). We have bumps fixing this in staging IIRC, but staging failed completely due to full disk several days ago and noone has restarted the jobs yet, so there are no binaries in sight.

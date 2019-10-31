From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Anki_2.1.15_fails_to_launch_on_19.09_with_=E2=80=9CError_lo?= =?utf-8?q?ading_graphics_driver=E2=80=A6=E2=80=9D?=
Date: Thu, 31 Oct 2019 10:56:49 +0000
Message-ID: <72311.c548315215@nixpkgs.nixlore.dev>
In-Reply-To: <72311@nixpkgs.nixlore.dev>
References: <72311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72311#issuecomment-548315215
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivan I am on the NVIDIA drivers as well and you are correct, it was indeed most likely a kernel module mismatch that not get corrected until I performed a reboot. Thank you, lesson learned (reboot desktops after an upgrade), and closing the issue.

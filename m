From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gstreamer: update to 1.4.0
Date: Tue, 22 Jul 2014 10:54:49 +0000
Message-ID: <3342.c49724237@nixpkgs.nixlore.dev>
In-Reply-To: <3342@nixpkgs.nixlore.dev>
References: <3342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3342#issuecomment-49724237
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Moreover, "mfcdec" was for HW decoder present on some embedded devices, so unlikely to affect us. IMHO the only remaining thing is that OpenGL image sink, which will need some re-testing (I don't know if/where it was previously used).

From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Staging merge
Date: Sun, 19 Jul 2015 14:16:34 +0000
Message-ID: <8844.c122664821@nixpkgs.nixlore.dev>
In-Reply-To: <8844@nixpkgs.nixlore.dev>
References: <8844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8844#issuecomment-122664821
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is strange about that Qt/Postgre build failure. Qt is built with Postgre support disabled. Also, the failure does not appear on `i686-linux`. That ALSA and PulseAudio are missing is normal for that module.

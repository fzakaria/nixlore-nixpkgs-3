From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: youtube-dl missing ffprobe and/or avprobe
Date: Sun, 13 Sep 2015 12:03:30 +0000
Message-ID: <5236.c139865315@nixpkgs.nixlore.dev>
In-Reply-To: <5236@nixpkgs.nixlore.dev>
References: <5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5236#issuecomment-139865315
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make `ffmpeg` available at run-time either by installing it into your profile or by modifying the `youtube-dl` expression to refer to it by a full  path. Pull requests that improve upon the current solution are very welcome!

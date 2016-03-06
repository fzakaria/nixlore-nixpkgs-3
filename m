From: "skrzyp" <skrzyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ahoviewer: init at 1.4.6
Date: Sun, 06 Mar 2016 13:23:59 +0000
Message-ID: <13667.c192888183@nixpkgs.nixlore.dev>
In-Reply-To: <13667@nixpkgs.nixlore.dev>
References: <13667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13667#issuecomment-192888183
X-GitHub-Login: skrzyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note about adding all of those `gst-plugins` at `buildInputs`, looks like Autotools can't detect gstreamer without them.

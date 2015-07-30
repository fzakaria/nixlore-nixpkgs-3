From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Samba: fix missing dependencies for building sambaFull
Date: Thu, 30 Jul 2015 16:21:19 +0000
Message-ID: <8269.c126389686@nixpkgs.nixlore.dev>
In-Reply-To: <8269@nixpkgs.nixlore.dev>
References: <8269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8269#issuecomment-126389686
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sambaFull now builds because I've dropped the heimdal compat patch. See 04356dc250dbd642dbebdc800da39566caff8644

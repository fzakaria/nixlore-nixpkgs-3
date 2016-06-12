From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mupdf: 1.8 -> 1.9
Date: Sun, 12 Jun 2016 18:49:30 +0000
Message-ID: <16160.c225453601@nixpkgs.nixlore.dev>
In-Reply-To: <16160@nixpkgs.nixlore.dev>
References: <16160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16160#issuecomment-225453601
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, thanks! I think Travis failure is because something is mounted `noexec` when it shouldn't be (I saw errors like this lately). I'm very pressed for free time now, so if someone beats me to testing and merging this I'll be glad.

From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-ffmpeg: remove duplicate patch
Date: Fri, 01 Jan 2027 13:33:07 +0000
Message-ID: <610048.c8282124424@nixpkgs.nixlore.dev>
In-Reply-To: <610048@nixpkgs.nixlore.dev>
References: <610048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610048#issuecomment-8282124424
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree, matching on exact filename is weird when we can just patch out the double patch.

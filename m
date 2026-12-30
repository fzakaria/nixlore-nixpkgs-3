From: "cepe" <cepe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: write transcoding.deleteSegments to encoding.xml
Date: Wed, 30 Dec 2026 21:00:28 +0000
Message-ID: <595182.c8234524283@nixpkgs.nixlore.dev>
In-Reply-To: <595182@nixpkgs.nixlore.dev>
References: <595182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595182#issuecomment-8234524283
X-GitHub-Login: cepe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#602757 fixes the same bug but changes the default to `false`. I kept `true` because it is the documented default, and because Jellyfin only rate-limits stream-copy remuxes (`-readrate 10`) when segment deletion is on. I'm fine with either default, and happy to change this PR or close it in favour of the other one. @fsnkty @minijackson, which would you prefer?

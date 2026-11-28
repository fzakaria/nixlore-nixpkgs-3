From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] qt6: fix cross for most modules
Date: Sat, 28 Nov 2026 18:37:34 +0000
Message-ID: <550761.c7243933231@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-7243933231
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128183734.lrMm5bmEKBqkTvFzjbLdi1ErsaHeTENZaMm8XC7ojQI@z>

Does this mean that literally every single Qt application ever will need these horrible defines on cross? I very much do not like this. We should really fix it so cmake finds the right thing automatically.

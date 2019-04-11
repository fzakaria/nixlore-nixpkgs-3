From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafx2: 2.4 -> 2.6
Date: Thu, 11 Apr 2019 20:57:49 +0000
Message-ID: <57739.c482311179@nixpkgs.nixlore.dev>
In-Reply-To: <57739@nixpkgs.nixlore.dev>
References: <57739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57739#issuecomment-482311179
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please split this into two PR's? Also for `fetchFrom` change, I think, you need to explain *much* more about what you are trying to achieve here. The big diff doesn't help with ease of review, splitting into smaller commits should help. Some other questions: is this change backward compatible? What steps did you already take to check that this doesn't break anything?

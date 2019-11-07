From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: snapshot-157 -> snapshot-161
Date: Thu, 07 Nov 2019 18:13:07 +0000
Message-ID: <71380.c551199029@nixpkgs.nixlore.dev>
In-Reply-To: <71380@nixpkgs.nixlore.dev>
References: <71380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71380#issuecomment-551199029
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why the build log doesn't say anything; I'm not sure why it even gets to the patching stage, I would have expected it to bail early due to the presence of `sandboxProfile`.

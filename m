From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] garcosim: Added tracefilegen and tracefilesim
Date: Thu, 19 May 2016 07:24:20 +0000
Message-ID: <15354.c220247252@nixpkgs.nixlore.dev>
In-Reply-To: <15354@nixpkgs.nixlore.dev>
References: <15354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15354#issuecomment-220247252
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 1., yea good idea. For 2, unfortunately I tried to just the original phases. But their package has some weird issue with their cmake that doesn't respect changing the installation prefix. It was just easier to use a builder.sh.

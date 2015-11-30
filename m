From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renoise: fix the file name and the hash
Date: Mon, 30 Nov 2015 15:13:21 +0000
Message-ID: <10664.c160657127@nixpkgs.nixlore.dev>
In-Reply-To: <10664@nixpkgs.nixlore.dev>
References: <10664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10664#issuecomment-160657127
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about create packages
renoise_3.0.1
renoise_3.0.1_demo
renoise_3.1_beta_4 (i will do this today)

and except for the demo version we make the sha sum a parameter, so we can use the better readable override parameter syntax ?

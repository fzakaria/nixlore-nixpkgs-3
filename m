From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airsonic: fix virtualHost option
Date: Tue, 04 Feb 2020 21:21:07 +0000
Message-ID: <78129.c582120801@nixpkgs.nixlore.dev>
In-Reply-To: <78129@nixpkgs.nixlore.dev>
References: <78129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78129#issuecomment-582120801
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Sorry, took a while until I found some time to try this. Unfortunately setting `recommendedProxySettings` breaks when there are other virtual hosts configured on the same machine and renders airsonic completely inaccessible.

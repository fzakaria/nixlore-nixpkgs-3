From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion: Update from 1.7.14 -> 1.8.5
Date: Tue, 31 Dec 2013 07:11:32 +0000
Message-ID: <1427.c31386161@nixpkgs.nixlore.dev>
In-Reply-To: <1427@nixpkgs.nixlore.dev>
References: <1427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1427#issuecomment-31386161
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, yeah we need to add serf. I'll build a module for it. I didn't realize that subversion implicitly accepted neon before and threw no errors when building with neon included. I'll submit a follow up as soon as i get serf built.

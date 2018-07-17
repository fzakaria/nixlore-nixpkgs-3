From: "bakape" <bakape@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 19:46:39 +0000
Message-ID: <43308.c405704974@nixpkgs.nixlore.dev>
In-Reply-To: <43308@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#issuecomment-405704974
X-GitHub-Login: bakape
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Chiiruno 
Honestly, just always use -f. import+fetch_tags is an optimisation that can be made at the user's discretion and should not be done automatically, imo. 

>hydron-fetch service runs every hour

Why the fuck? Why would you ever DoS gelbooru like that? Imagine you have 10k images. Why would you refetch tags for all of them every hour?

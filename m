From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replace resumeDevice with autodetection of hibernation partition
Date: Wed, 24 Sep 2014 10:01:40 +0000
Message-ID: <4244.c56649233@nixpkgs.nixlore.dev>
In-Reply-To: <4244@nixpkgs.nixlore.dev>
References: <4244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4244#issuecomment-56649233
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I have missed exactly the case when the file would be used -- for it, resumeDevice will likely be needed. I'll fix this later and test with file; don't pull this for now.

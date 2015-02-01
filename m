From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New packages: Hunspell dictionaries for English, Spanish, Italian and French.
Date: Sun, 01 Feb 2015 14:44:05 +0000
Message-ID: <5905.c72367340@nixpkgs.nixlore.dev>
In-Reply-To: <5905@nixpkgs.nixlore.dev>
References: <5905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5905#issuecomment-72367340
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @edwtjo, I have a better understanding now of how these things are supposed to be packaged. 

I noticed, though, that some details about the Italian dictionary leaked into the general `mkDict`. I guess it is not that bad, as these derivations are quite self contained within this single file and no one will care. But perhaps next time me or somebody else adds a dictionary, that could be cleaned up too. 

Thanks for your hints, and for taking the time to improve and merge this :)

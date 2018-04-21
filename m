From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify is broken
Date: Sat, 21 Apr 2018 01:32:52 +0000
Message-ID: <39208.c383257714@nixpkgs.nixlore.dev>
In-Reply-To: <39208@nixpkgs.nixlore.dev>
References: <39208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39208#issuecomment-383257714
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I am the author of that update, but I don't have any insights about what is going on, it works on my system. 

I just updated the version, it complained about not finding `libcurl-gnutls.so.4`, and I overrode `curl` to have `gnutls` support. I don't think reverting the patch is an option since Spotify already deleted the old version from their repository.

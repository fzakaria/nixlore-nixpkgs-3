From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy service requires configuration option, prints confusing error message when not present
Date: Sat, 30 Jul 2016 18:32:58 +0000
Message-ID: <17381.c236381689@nixpkgs.nixlore.dev>
In-Reply-To: <17381@nixpkgs.nixlore.dev>
References: <17381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17381#issuecomment-236381689
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use mopidy, but another solution to this issue is to simply set a default value (empty string, "") for `services.mopidy.configuration`. Whether that makes sense for mopidy is another question :-)

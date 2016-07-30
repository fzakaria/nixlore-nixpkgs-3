From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy service requires configuration option, prints confusing error message when not present
Date: Sat, 30 Jul 2016 17:12:02 +0000
Message-ID: <17381.c236377072@nixpkgs.nixlore.dev>
In-Reply-To: <17381@nixpkgs.nixlore.dev>
References: <17381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17381#issuecomment-236377072
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that `services.mopidy.configuration` is mandatory and that the NixOS module lacks an assertion that can provide users a more friendly message than the current situation.

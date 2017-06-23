From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv is not compiled with vaapi support
Date: Fri, 23 Jun 2017 17:19:21 +0000
Message-ID: <26786.c310724030@nixpkgs.nixlore.dev>
In-Reply-To: <26786@nixpkgs.nixlore.dev>
References: <26786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26786#issuecomment-310724030
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Anyway, we should either remove these or add a `config.mpv.<option>` for all the others. It doesn't make much sense to have only a few options configurable this way.

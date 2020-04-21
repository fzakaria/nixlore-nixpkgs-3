From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alertmanager behaviour changed on upgrade from 19.09 -> 20.03
Date: Tue, 21 Apr 2020 18:22:47 +0000
Message-ID: <85660.c617333401@nixpkgs.nixlore.dev>
In-Reply-To: <85660@nixpkgs.nixlore.dev>
References: <85660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85660#issuecomment-617333401
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could start it with `--log.level=debug` and look in the browser console for errors.

From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Fri, 03 Apr 2020 03:27:42 +0000
Message-ID: <84105.c608209361@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-608209361
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Required systemd unit will start automatically.

Will it get stopped when i close the session, like in the solution above?

I had to explicitely enable restarts, but i think that can get added upstream to the generator template.

`serviceConfig.Restart = "always";`

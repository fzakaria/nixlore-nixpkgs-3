From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Custom Lua Modules for AwesomeWM Broke
Date: Thu, 25 Dec 2014 11:02:23 +0000
Message-ID: <5462.c68099001@nixpkgs.nixlore.dev>
In-Reply-To: <5462@nixpkgs.nixlore.dev>
References: <5462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5462#issuecomment-68099001
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please use `inherit lua;` in the override? Feel free to open a PR I will merge then.

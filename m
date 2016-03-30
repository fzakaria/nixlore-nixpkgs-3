From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5 konsole terminal isn't working: displaying hundreds of tiny unreadable lines
Date: Wed, 30 Mar 2016 12:56:43 +0000
Message-ID: <13519.c203419671@nixpkgs.nixlore.dev>
In-Reply-To: <13519@nixpkgs.nixlore.dev>
References: <13519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13519#issuecomment-203419671
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fkz sounds reasonable. Occasionally I do see a thin white line. 

I just tested with a new user as well, and indeed, the problem does not occur in that case.
The question is now what causes this. One would expect it to be the configuration. I've deleted all konsole configuration files, but that didn't solve it though.

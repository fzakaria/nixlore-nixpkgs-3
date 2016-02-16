From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gettextWithExpat isn't compatible with git
Date: Tue, 16 Feb 2016 21:06:28 +0000
Message-ID: <13047.c184874481@nixpkgs.nixlore.dev>
In-Reply-To: <13047@nixpkgs.nixlore.dev>
References: <13047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13047#issuecomment-184874481
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There. There is also an issue with gettext.sh in the gettextWithExpat package. The difference with just gettext is that it's wrapped and it's probably interfering with the hacky source detection in the target script.

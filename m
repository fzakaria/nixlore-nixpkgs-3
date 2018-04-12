From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something happened to some part of font rendering on 17.09
Date: Thu, 12 Apr 2018 13:04:46 +0000
Message-ID: <31294.c380797808@nixpkgs.nixlore.dev>
In-Reply-To: <31294@nixpkgs.nixlore.dev>
References: <31294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31294#issuecomment-380797808
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Java font rendering issue still exists for me today in 18.03, experienced with *umlet* and *astah-community* packages. Extracting the command line from the wrapper and manually inserting `-Dawt.useSystemAAFontSettings=on -Dswing.aatext=true` works around the issue.

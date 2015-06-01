From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default consoleFont don't show UTF-8 characters
Date: Mon, 01 Jun 2015 17:34:19 +0000
Message-ID: <8107.c107649048@nixpkgs.nixlore.dev>
In-Reply-To: <8107@nixpkgs.nixlore.dev>
References: <8107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8107#issuecomment-107649048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think distros often use Terminus. I've got `consoleFont = "Lat2-Terminus16";` for years, and it shows those characters fine. (Though I rarely use the X-less console.)

What about making it the default? Any opinions? No additional packages are needed &ndash; it's included with the basic set.

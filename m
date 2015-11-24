From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Fixed typo."
Date: Tue, 24 Nov 2015 21:43:34 +0000
Message-ID: <11240.c159413989@nixpkgs.nixlore.dev>
In-Reply-To: <11240@nixpkgs.nixlore.dev>
References: <11240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11240#issuecomment-159413989
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually think it's fine to leave them without dollars in the list below, as it's stated to be list of variables where it's described what each means (each is described to contain some phases). However, the reverted part is the _value_ of `phases` variable, and it's rather key thing to signify what is expanded and what isn't.

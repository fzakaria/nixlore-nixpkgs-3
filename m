From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Sun, 02 Feb 2020 13:45:48 +0000
Message-ID: <29661.c581137097@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-581137097
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm it was ok back then in July 2019 when I was testing it, but I was using NixOS 19.03.  

Since I use 19.09 however, I did three or four checks , and I got errors building cling at 3/4 different places. But the errors seems different than before: they don't happen at compile stage, but at linking stage. 

Each time (for example it was at 94%,95%, and 72% progress during build) there was no sufficient information in the error message. Something like "make failed with exit code 2", which means "Make Encountered Errors".

I have not investigated further yet.

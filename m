From: "adevress" <adevress@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Python libraries in neuron package
Date: Thu, 01 Sep 2016 11:45:10 +0000
Message-ID: <17914.c244054590@nixpkgs.nixlore.dev>
In-Reply-To: <17914@nixpkgs.nixlore.dev>
References: <17914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17914#issuecomment-244054590
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh  Ok I found the issue, the old prefix was not renamed properly, sorry for that.

Thank you for your testing @FRidh 

I just fixed it and tested it in an isolated python environment. The fix is available in this pull request #18187

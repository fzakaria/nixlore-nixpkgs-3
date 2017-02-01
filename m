From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroku fails to run due to invalid interpreter
Date: Wed, 01 Feb 2017 09:36:02 +0000
Message-ID: <15262.c276612527@nixpkgs.nixlore.dev>
In-Reply-To: <15262@nixpkgs.nixlore.dev>
References: <15262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15262#issuecomment-276612527
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg the wrapper script does not seem to pass any command line arguments, so heroku is useless now. (might be worth a separate issue, but I'm in a hurry.)

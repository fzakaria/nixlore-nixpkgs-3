From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Fri, 15 Mar 2019 14:02:53 +0000
Message-ID: <37864.c473297728@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-473297728
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rkoe I had a similar situation.  To make sure you catch all possible culprits, you can try what I outlined [here](55994#issuecomment-467038055) (if you haven't already done so).  The problem is not between 5.10 and 5.11, but between 5.11.1 and 5.11.3.

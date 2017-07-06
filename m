From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the difference between wrapped and unwrapped packages? (Firefox e.g.)
Date: Thu, 06 Jul 2017 10:57:54 +0000
Message-ID: <27164.c313364512@nixpkgs.nixlore.dev>
In-Reply-To: <27164@nixpkgs.nixlore.dev>
References: <27164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27164#issuecomment-313364512
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jarry9 
Hi,

I may be misunderstanding the question, but here goes anyway:
Have you looked at the content of wrapped packages?
They are scripts that call the unwrapped package after setting some environment variables.

I hope that answers your question.

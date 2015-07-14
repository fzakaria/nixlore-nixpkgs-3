From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Issue 8152 - Reduce number of attribute set created by replaceChars.
Date: Tue, 14 Jul 2015 09:25:23 +0000
Message-ID: <8806.c121178536@nixpkgs.nixlore.dev>
In-Reply-To: <8806@nixpkgs.nixlore.dev>
References: <8806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8806#issuecomment-121178536
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: 

However, it's probably better to add `replaceChars` as a built-in function. Anything using `stringAsChars` is going to be horribly inefficient.

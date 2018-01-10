From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meltdown and Spectre Patches for nixOS
Date: Wed, 10 Jan 2018 12:03:39 +0000
Message-ID: <33689.c356583100@nixpkgs.nixlore.dev>
In-Reply-To: <33689@nixpkgs.nixlore.dev>
References: <33689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33689#issuecomment-356583100
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ami-2bd87953` is not patched. 
The `17.09` channel is though so if you upgrade you will get the meltdown and spectre fixes.

@edolstra needs to generate new AMIs (which I think he said somewhere he was going to do soon).

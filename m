From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitolite: 'dataDir' option
Date: Sat, 01 Nov 2014 23:17:21 +0000
Message-ID: <4773.c61387415@nixpkgs.nixlore.dev>
In-Reply-To: <4773@nixpkgs.nixlore.dev>
References: <4773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4773#issuecomment-61387415
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar it clutters configurations with options that can be defined elsewhere. It's why the configuration works this way otherwise one would have to redefine all the options everytime.

From: "philip-wernersbach" <philip-wernersbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 1.0.1 -> 1.1.0
Date: Thu, 29 Dec 2016 16:47:01 +0000
Message-ID: <21416.c269657693@nixpkgs.nixlore.dev>
In-Reply-To: <21416@nixpkgs.nixlore.dev>
References: <21416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21416#issuecomment-269657693
X-GitHub-Login: philip-wernersbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan No, we're using Mesos 1.0.1 on CentOS, installed via Nix and Disnix (@svanderburg). Except for the problems noted [here](https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-255836517) and [here](https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-256209691), which I've fixed with hacks, everything is working well for our use case. Which is using Marathon with the Mesos containerizer.

From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/environment: make default shell aliases overridable
Date: Fri, 11 Aug 2017 10:10:00 +0000
Message-ID: <28072.c321775471@nixpkgs.nixlore.dev>
In-Reply-To: <28072@nixpkgs.nixlore.dev>
References: <28072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28072#issuecomment-321775471
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil
I have applied your second suggestion from [this comment](https://github.com/NixOS/nixpkgs/pull/28072#discussion_r132184121) with d0511d2.

I saw no need to add an extra section to the nixos manual.
The description is very specific to `environment.shellAliases`.
This is why i added the documentation to  the option description.

Please tell me what you think.

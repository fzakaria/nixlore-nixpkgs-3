From: "inanna-malick" <inanna-malick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add tips for resolving https issues in containers
Date: Fri, 27 Jan 2017 01:03:16 +0000
Message-ID: <22183.c275562328@nixpkgs.nixlore.dev>
In-Reply-To: <22183@nixpkgs.nixlore.dev>
References: <22183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22183#issuecomment-275562328
X-GitHub-Login: inanna-malick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k0001 good point. I was putting the note at the end of the section because the problem will probably only occur when the docker container is built from scratch (with no base image to provide basic networking utils).

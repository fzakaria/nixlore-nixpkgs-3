From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Munge changes permissions of password file to 700
Date: Wed, 30 Jan 2019 16:07:38 +0000
Message-ID: <54947.c459001904@nixpkgs.nixlore.dev>
In-Reply-To: <54947@nixpkgs.nixlore.dev>
References: <54947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54947#issuecomment-459001904
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. It should not be 0700. At least the executable bit makes no sense here. We can change it to the recommendation 0400.

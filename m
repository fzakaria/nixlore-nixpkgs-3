From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cheesecutter: init at unstable-2019-12-06
Date: Thu, 19 Mar 2020 19:47:12 +0000
Message-ID: <82666.r378039444@nixpkgs.nixlore.dev>
In-Reply-To: <82666@nixpkgs.nixlore.dev>
References: <82666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82666#pullrequestreview-378039444
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I generally prefer patching the elf, rather than wrapping, as it composes better if addition wrapping is needed else where

From: "velovix" <velovix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxterminal: init at 0.3.1
Date: Tue, 02 Jan 2018 08:05:43 +0000
Message-ID: <33240.c354717329@nixpkgs.nixlore.dev>
In-Reply-To: <33240@nixpkgs.nixlore.dev>
References: <33240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33240#issuecomment-354717329
X-GitHub-Login: velovix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following the advice of @jtojnar I've removed the XML catalog combining setup hook in favor of a solution that patches the m4 file to respect the XML_CATALOG_FILES environment variable.

@Ericson2314: This sidesteps the problems you had found with the setup hook solution. Please take a look.

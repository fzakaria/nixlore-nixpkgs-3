From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tomcat: add purifyOnStart option
Date: Tue, 30 Oct 2018 19:28:30 +0000
Message-ID: <44303.c434437645@nixpkgs.nixlore.dev>
In-Reply-To: <44303@nixpkgs.nixlore.dev>
References: <44303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44303#issuecomment-434437645
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> What is your mental model of where these files would actually (probably) come from? Is there a need to add an option to extend the whitelist?
>It could be something like custom logs, or data files/directories created by web applications. In this case, an explicit whitelist would be beneficial. However, I don't think this use case will appear (or at least appear frequently), so it's not worth adding an option now, until someone actually needs/requests it.

To me that sounds like an argument for a blacklist (if anything extra is created it is custom logs or data files, and we keep the known logs and session data files). But I won't use the module anyway.

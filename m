From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Sun, 04 Oct 2020 18:12:25 +0000
Message-ID: <287.c703293889@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-703293889
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@StefanSchroeder 
In your message you've never mentioned the nixpkgs manual. Have you seen this section:
https://nixos.org/manual/nixpkgs/stable/#sec-language-texlive-custom-packages
Is there something that you find missing there?

Regarding the generic wrapper, I would rather discuss it in a separate issue. And also I would like to mention that IIRC there weren't any non-texlive packages submitted to nixpkgs. Before we look into implementing any generic CTAN wrappers, it would be nice to see some concrete use cases.

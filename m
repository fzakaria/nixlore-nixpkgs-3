From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 02:43:51 +0000
Message-ID: <47697.c426494279@nixpkgs.nixlore.dev>
In-Reply-To: <47697@nixpkgs.nixlore.dev>
References: <47697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697#issuecomment-426494279
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's some details about the better deep-linking mentioned:

The current manual has this weird wart (imho) where the table of contents seems to show sections of the installation guide, but they instead link to *additional notes* about the installation process. I myself remember having trouble finding the right parts when diving in initially.

![image](https://user-images.githubusercontent.com/132835/46387342-4d59f280-c694-11e8-9da5-99be6f2ff959.png)

The new structure actually shows the main "movements" in the installation as discrete sections, with a new section describing *additional notes*. Furthermore, it will help helpers help helpees (!!) by allowing them to link a *specific* subsection of the installation section.

![image](https://user-images.githubusercontent.com/132835/46387361-6367b300-c694-11e8-9f48-ceca574fdf48.png)

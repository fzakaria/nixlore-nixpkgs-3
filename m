From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/tree: remove empty title files
Date: Tue, 22 Sep 2026 15:07:42 +0000
Message-ID: <565872.rc4073181390@nixpkgs.nixlore.dev>
In-Reply-To: <565872.patch.f6a4540be612@nixpkgs.nixlore.dev>
References: <565872@nixpkgs.nixlore.dev> <565872.patch.f6a4540be612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565872#discussion_r4073181390
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260922150742.b00Rxz8LiRLzLtXXZQE3p362lBzhzPBJy5durf0bWm4@z>

> diff --git a/doc/getting-started/getting-started.part.md b/doc/getting-started/getting-started.part.md
> @@ -1 +0,0 @@
> -# Getting started {#getting-started}

Those files served as major headlines in the continuous html of the manual. Removing them also broke the current html manual since its one big document which you can continuously scoll. This is missing some of its headlines now.

https://github.com/user-attachments/assets/8f24d886-9dad-4d71-ba43-e0ea6c155d53

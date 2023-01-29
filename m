From: "ahirner" <ahirner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk-222.0.0: "The signurl command requires the pyopenssl library"
Date: Sun, 29 Jan 2023 09:26:22 +0000
Message-ID: <67094.c1407610039@nixpkgs.nixlore.dev>
In-Reply-To: <67094@nixpkgs.nixlore.dev>
References: <67094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67094#issuecomment-1407610039
X-GitHub-Login: ahirner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr can confirm the error with recent pkgs:
```
❯ gcloud --version
Google Cloud SDK 408.0.1
bq 2.0.81
core 2022.11.01
gcloud-crc32c 1.0.0
gsutil 5.16
```

> There's a comment about this change in the PR: https://github.com/NixOS/nixpkgs/pull/141773

Couldn't find it in commit history nor github discussion thread. What was the comment? Knowing the reason for this change will be helpful to open a new issue.

From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Mon, 28 Oct 2019 13:57:22 +0000
Message-ID: <54530.c546958101@nixpkgs.nixlore.dev>
In-Reply-To: <54530@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#issuecomment-546958101
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Its for covenience mainly. I guess each one could itself be a different target. Sort of like vimHugex.

On 28 October 2019 23:19:57 GMT+11:00, Frederik Rietdijk <notifications@github.com> wrote:
>FRidh commented on this pull request.
>
>
>
>> @@ -1345,6 +1345,15 @@ in
>
>   duperemove = callPackage ../tools/filesystems/duperemove { };
>
>+  dvc = callPackage ../applications/version-management/dvc { };
>+
>+  dvc-with-remotes = callPackage
>../applications/version-management/dvc {
>
>Is this variant needed? Users can override themselves, not.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/54530#pullrequestreview-307807549

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.

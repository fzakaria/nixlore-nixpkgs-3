From: "sprock" <sprock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add CERN's 'root' Application Framework
Date: Fri, 17 Jan 2014 12:15:40 +0000
Message-ID: <1520.c32601063@nixpkgs.nixlore.dev>
In-Reply-To: <1520@nixpkgs.nixlore.dev>
References: <1520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1520#issuecomment-32601063
X-GitHub-Login: sprock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

On 01/17/2014 07:20 AM, Peter Simons wrote:

> @sprock https://github.com/sprock, you created a branch called 
> |submit/root| for this pull request in your repository. That is the 
> brach you need to push to to update the pull request, too. Updating 
> the |master| branch won't have any effect on this pull request.
> 
> —
> Reply to this email directly or view it on GitHub 
> https://github.com/NixOS/nixpkgs/pull/1520#issuecomment-32596133.
> 
> olivine nixpkgs $ git status
> 
> # On branch master
> 
> nothing to commit, working directory clean
> olivine nixpkgs $ git checkout submit/root
> Switched to branch 'submit/root'
> Your branch is behind 'master' by 1 commit, and can be fast-forwarded.
>    (use "git pull" to update your local branch)
> olivine nixpkgs $ git pull
>  From .
> - branch            master     -> FETCH_HEAD
>   Updating 4d89c18..b65b349
>   Fast-forward
>   pkgs/applications/science/math/fricas/default.nix | 22 
>   ++++++++++++++++++++++
>   1 file changed, 22 insertions(+)
>   create mode 100644 pkgs/applications/science/math/fricas/default.nix

If I git push submit/root now I assume you'll get the fricas package I 
fixed yesterday, maybe along with root, maybe not.

Roger

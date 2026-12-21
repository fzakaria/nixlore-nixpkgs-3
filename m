From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.56.1 -> 2.98.0
Date: Mon, 21 Dec 2026 22:33:17 +0000
Message-ID: <605663.c7928871828@nixpkgs.nixlore.dev>
In-Reply-To: <605663@nixpkgs.nixlore.dev>
References: <605663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605663#issuecomment-7928871828
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just the Git packages and their test suites.

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 1e69be93f90631933f1b6cb823bc985c152d2575 → e2dfb788bac6626a67918e7a8563b890804641c0
```sh
npb -p gitMinimal -p git -p gitSVN -p gitFull -s x86_64-linux --base 1e69be93f90631933f1b6cb823bc985c152d2575 --head e2dfb788bac6626a67918e7a8563b890804641c0
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 118 packages (34 unique)
- `git.tests.buildbot-integration` = `gitSVN.tests.buildbot-integration` = `gitFull.tests.buildbot-integration` = `gitMinimal.tests.buildbot-integration`
- `git.tests.cached-prefetch-avoids-fetch` = `gitSVN.tests.cached-prefetch-avoids-fetch` = `gitFull.tests.cached-prefetch-avoids-fetch` = `gitMinimal.tests.cached-prefetch-avoids-fetch`
- `git.tests.collect-rev` = `gitSVN.tests.collect-rev` = `gitFull.tests.collect-rev` = `gitMinimal.tests.collect-rev`
- `git.tests.deep-describe-tag` = `gitSVN.tests.deep-describe-tag` = `gitFull.tests.deep-describe-tag` = `gitMinimal.tests.deep-describe-tag`
- `git.tests.describe-tag-and-parent-rev` = `gitSVN.tests.describe-tag-and-parent-rev` = `gitFull.tests.describe-tag-and-parent-rev` = `gitMinimal.tests.describe-tag-and-parent-rev`
- `git.tests.describe-tag-from-rev` = `gitSVN.tests.describe-tag-from-rev` = `gitFull.tests.describe-tag-from-rev` = `gitMinimal.tests.describe-tag-from-rev`
- `git.tests.describe-tag` = `gitSVN.tests.describe-tag` = `gitFull.tests.describe-tag` = `gitMinimal.tests.describe-tag`
- `git.tests.dumb-http-signed-tag` = `gitSVN.tests.dumb-http-signed-tag` = `gitFull.tests.dumb-http-signed-tag` = `gitMinimal.tests.dumb-http-signed-tag`
- `git.tests.fetchTags` = `gitSVN.tests.fetchTags` = `gitFull.tests.fetchTags` = `gitMinimal.tests.fetchTags`
- `git.tests.leave-git` = `gitSVN.tests.leave-git` = `gitFull.tests.leave-git` = `gitMinimal.tests.leave-git`
- `git.tests.parent-rev-nogit` = `gitSVN.tests.parent-rev-nogit` = `gitFull.tests.parent-rev-nogit` = `gitMinimal.tests.parent-rev-nogit`
- `git.tests.parent-rev` = `gitSVN.tests.parent-rev` = `gitFull.tests.parent-rev` = `gitMinimal.tests.parent-rev`
- `git.tests.prefetch-git-no-add-path` = `gitSVN.tests.prefetch-git-no-add-path` = `gitFull.tests.prefetch-git-no-add-path` = `gitMinimal.tests.prefetch-git-no-add-path`
- `git.tests.rootDir` = `gitSVN.tests.rootDir` = `gitFull.tests.rootDir` = `gitMinimal.tests.rootDir`
- `git.tests.simple-deep-nogit` = `gitSVN.tests.simple-deep-nogit` = `gitFull.tests.simple-deep-nogit` = `gitMinimal.tests.simple-deep-nogit`
- `git.tests.simple-deep-tag-nogit` = `gitSVN.tests.simple-deep-tag-nogit` = `gitFull.tests.simple-deep-tag-nogit` = `gitMinimal.tests.simple-deep-tag-nogit`
- `git.tests.simple-deep-tag` = `gitSVN.tests.simple-deep-tag` = `gitFull.tests.simple-deep-tag` = `gitMinimal.tests.simple-deep-tag`
- `git.tests.simple-deep` = `gitSVN.tests.simple-deep` = `gitFull.tests.simple-deep` = `gitMinimal.tests.simple-deep`
- `git.tests.simple-tag` = `gitSVN.tests.simple-tag` = `gitFull.tests.simple-tag` = `gitMinimal.tests.simple-tag`
- `git.tests.simple` = `gitSVN.tests.simple` = `gitFull.tests.simple` = `gitMinimal.tests.simple`
- `git.tests.sparseCheckoutNonConeMode` = `gitSVN.tests.sparseCheckoutNonConeMode` = `gitFull.tests.sparseCheckoutNonConeMode` = `gitMinimal.tests.sparseCheckoutNonConeMode`
- `git.tests.sparseCheckout` = `gitSVN.tests.sparseCheckout` = `gitFull.tests.sparseCheckout` = `gitMinimal.tests.sparseCheckout`
- `git.tests.submodule-deep` = `gitSVN.tests.submodule-deep` = `gitFull.tests.submodule-deep` = `gitMinimal.tests.submodule-deep`
- `git.tests.submodule-leave-git-deep` = `gitSVN.tests.submodule-leave-git-deep` = `gitFull.tests.submodule-leave-git-deep` = `gitMinimal.tests.submodule-leave-git-deep`
- `git.tests.submodule-leave-git` = `gitSVN.tests.submodule-leave-git` = `gitFull.tests.submodule-leave-git` = `gitMinimal.tests.submodule-leave-git`
- `git.tests.submodule-revision-count` = `gitSVN.tests.submodule-revision-count` = `gitFull.tests.submodule-revision-count` = `gitMinimal.tests.submodule-revision-count`
- `git.tests.submodule-simple` = `gitSVN.tests.submodule-simple` = `gitFull.tests.submodule-simple` = `gitMinimal.tests.submodule-simple`
- `git.tests.withGitConfig` = `gitSVN.tests.withGitConfig` = `gitFull.tests.withGitConfig` = `gitMinimal.tests.withGitConfig`
- `gitFull.tests.git-svn-version`
- `gitFull`
- `gitMinimal`
- `gitSVN.tests.git-svn-version`
- `gitSVN`
- `git`

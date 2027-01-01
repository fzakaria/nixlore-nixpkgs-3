From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github: Bump peter-evans/create-pull-request from 8.1.4 to 8.1.5
Date: Fri, 01 Jan 2027 16:25:50 +0000
Message-ID: <610209.patch.94975c8eeb8b@nixpkgs.nixlore.dev>
In-Reply-To: <610209@nixpkgs.nixlore.dev>
References: <610209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610209/commits/94975c8eeb8b9d98030f10ecba16acf0dd9c1057
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-pull-request](https://github.com/peter-evans/create-pull-request) from 8.1.4 to 8.1.5.
- [Release notes](https://github.com/peter-evans/create-pull-request/releases)
- [Commits](https://github.com/peter-evans/create-pull-request/compare/197560e40247a4a511e4a792e6dbcfbcabd37b03...e5b5aa8e18f676760a46ca8f5678522165749f77)

---
updated-dependencies:
- dependency-name: peter-evans/create-pull-request
  dependency-version: 8.1.5
  dependency-type: direct:production
  update-type: version-update:semver-patch
...

Signed-off-by: dependabot[bot] <support@github.com>
(cherry picked from commit 94fd085239d8dc3854c2455f6c9f455363bdedc4)
---
 .github/workflows/teams.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/teams.yml b/.github/workflows/teams.yml
index c52e26084e38..b24cd71030ef 100644
--- a/.github/workflows/teams.yml
+++ b/.github/workflows/teams.yml
@@ -66,7 +66,7 @@ jobs:
           echo "git-string=$name <$email>" >> "$GITHUB_OUTPUT"
 
       - name: Create Pull Request
-        uses: peter-evans/create-pull-request@197560e40247a4a511e4a792e6dbcfbcabd37b03 # v8.1.4
+        uses: peter-evans/create-pull-request@e5b5aa8e18f676760a46ca8f5678522165749f77 # v8.1.5
         with:
           token: ${{ steps.app-token.outputs.token }}
           add-paths: maintainers/github-teams.json

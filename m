From: "Luke Adams" <luke.adams@belljar.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] work on search
Date: Sat, 03 Feb 2018 15:38:06 +0000
Message-ID: <34558.patch.9dc3f2d966ff@nixpkgs.nixlore.dev>
In-Reply-To: <34558@nixpkgs.nixlore.dev>
References: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558/commits/9dc3f2d966ff3f335a1dad4bc83f9bd249601ce0
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doxygen/header.html | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/doxygen/header.html b/doxygen/header.html
index 7210102bfeee..0a87f20e8d72 100644
--- a/doxygen/header.html
+++ b/doxygen/header.html
@@ -43,11 +43,21 @@
                               Nixpkgs Internals
                           </a>
                         </li>
-                        $search
-                        <form class="navbar-search" method="get" action="https://www.google.com/search">
-                            <input name="q" type="text" class="search-query span2" placeholder="Search nixos.org"/>
+                        <div class="navbar-search" method="get" action="javascript:void(0);">
+                            <input name="q" type="text" class="search-query span2" placeholder="Search internals"/>
                             <input name="sitesearch" type="hidden" value="nixos.org"/>
-                          </form>
+                        </div>
+
+                        <!-- <div id="MSearchBox" class="MSearchBoxInactive navbar-search">
+                                <span class="left">
+                                  <img id="MSearchSelect" src="search/mag_sel.png" onmouseover="return searchBox.OnSearchSelectShow()" onmouseout="return searchBox.OnSearchSelectHide()" alt="">
+                                  <input type="text" id="MSearchField" class="search-query span2" value="Search" accesskey="S" onfocus="searchBox.OnSearchFieldFocus(true)" onblur="searchBox.OnSearchFieldFocus(false)" onkeyup="searchBox.OnSearchFieldChange(event)">
+                                  </span><span class="right">
+                                    <a id="MSearchClose" href="javascript:searchBox.CloseResultsWindow()" style="display: none;"><img id="MSearchCloseImg" border="0" src="search/close.png" alt=""></a>
+                                  </span>
+                                </div> -->
+
+
                         </div>
                       </div>
                     </div>
